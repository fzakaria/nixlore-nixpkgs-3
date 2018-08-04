From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] b2sum: init at 20160619
Date: Sat, 04 Aug 2018 18:49:34 +0000
Message-ID: <44459.c410469965@nixpkgs.nixlore.dev>
In-Reply-To: <44459@nixpkgs.nixlore.dev>
References: <44459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44459#issuecomment-410469965
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really sure I buy argument 1 that having multiple hash functions is necessarily worth adding this package. People always think they can choose something better because of their particular know-how, but the actual users who *can* do this are relatively small -- to the detriment and confusion of other, more ordinary users. BLAKE2b is a perfectly fine and robust hash function for the use-cases b2sum is intended for (file hashes, more or less), and it should already be faster than MD5 or sha1sum which I'd consider unsafe, not to mention SHA2 variants:

```
root@link> dd if=/dev/urandom of=test bs=1024 count=$((1024*1024))
1048576+0 records in
1048576+0 records out
1073741824 bytes (1.1 GB, 1.0 GiB) copied, 17.3029 s, 62.1 MB/s
root@link> cat test > /dev/null # prewarm disk cache
root@link> time md5sum test
e99888c6e9ace85a6bd5716e10355526  test
md5sum test  1.48s user 0.08s system 99% cpu 1.556 total
root@link> time b2sum test
e02d2c9dfe6b6216a5c81d155f75875c15ca51ffdcfea8ae1e984d6862f449212b4eb2e6bc8506d4162a1a254753327df7cc58510a4474b9d8887c8afb06ac7a  test
b2sum test  1.30s user 0.09s system 99% cpu 1.389 total
root@link> time sha1sum test
f449d243faec4e432e69b6d36114b9d6bf9d1407  test
sha1sum test  1.53s user 0.12s system 99% cpu 1.654 total
root@link> time sha256sum test
55d0fffd7e5b9377be427f1ef82557ab4d5a37bb3098c428a831dc51cdfcf163  test
sha256sum test  3.75s user 0.10s system 99% cpu 3.855 total
```

Personally, I consider "algorithm flexibility" for things like this -- that are mostly inconsequential and confusing to non-familiar/'crypto' users -- to be anti-features.

While blake2b is a 64-bit hash function, I don't think our (relatively small) 32-bit userbase should really worry about having multiple hash functions for e.g. blake2s for some efficiency gains. Having multiple hash functions also makes it unclear which one you used, and which package people should use for doing their hash comparisons (especially because any use or installation of `b2sum` will conflict with/override coreutils' installation), though BLAKE2b is already the default for the original b2sum as well.

There's an argument the parallel versions *might* be worth having, but frankly I don't find that super convincing as an argument for duplicating an already existing utility that seems perfectly adequate on its own, although I admit some people may disagree.

---

I also don't buy argument 2: MacOS already has coreutils in stdenv, does it not? And it comes with b2sum (I verified this by looking at Hydra closures, as I have no macOS machines). It has to work, so I'm not sure there's any problem there at all. And "future BSDs" are not a good argument for adding packages and/or increasing the footprint of nixpkgs, in my opinion (Actually, I consider Nix-on-not-Linux a misguided 'feature' that largely penalizes the vast majority of users who are on Linux by complexifying build expressions -- though I accept macOS as a valid target -- but that's neither here nor there). Besides, I suspect trying to truly remove coreutils semantics from the majority of Nix build expressions that use them via `stdenv` (and, by doing so, allowing coreutils, and thus `b2sum` to be moved out of the closure of `stdenv`) to be a complexity nightmare of huge proportions that would affect a huge amount of packages.

Tentatively adding features that are based on potential future users (that historically have fallen to bitrot very quickly) for relatively minor reasons seems like a bad idea, and can always be rectified in the future _if_ needed. We can just cross that bridge later.

---

I generally don't (and haven't, I think) put hard rejections on package additions, but I'm rather disinclined to accept this addition, personally. I can't say that my opinion weighs more heavily than anyone elses, though (I'm just an average maintainer).
