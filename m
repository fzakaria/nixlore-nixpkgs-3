From: "kholdrex" <kholdrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.langdetect-rs: init at 0.1.1
Date: Sun, 27 Dec 2026 19:08:05 +0000
Message-ID: <608126.c8128199147@nixpkgs.nixlore.dev>
In-Reply-To: <608126@nixpkgs.nixlore.dev>
References: <608126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608126#issuecomment-8128199147
X-GitHub-Login: kholdrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff looks good, can you run a nixpkgs review when you have a moment

I ran nixpkgs-review on aarch64-linux, and langdetect-rs built successfully.

unstructured fails because of a moviepy test failure (test_read_transparent_video with FFmpeg 9). It's also broken on master, and there's a fix in #608135.

- moviepy on Hydra: https://hydra.nixos.org/build/358707710
- unstructured on Hydra: https://hydra.nixos.org/build/358708098
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608126`
Commit: `4110f039dcf456032268b12e16e192c58094e0ec`

---
### `aarch64-linux`
<details>
  <summary>❌ 1 package failed to build:</summary>
  <ul>
    <li>python314Packages.unstructured</li>
  </ul>
</details>
<details>
  <summary>✅ 2 packages built:</summary>
  <ul>
    <li>python314Packages.langdetect-rs</li>
    <li>python315Packages.langdetect-rs</li>
  </ul>
</details>
```
