From: "mat8913" <mat8913@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam cannot connect to friends network
Date: Sun, 05 Aug 2018 07:27:07 +0000
Message-ID: <44254.c410501548@nixpkgs.nixlore.dev>
In-Reply-To: <44254@nixpkgs.nixlore.dev>
References: <44254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44254#issuecomment-410501548
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps I should've tried this earlier, but launching Steam as `TZ="Australia/Sydney" steam` also works for me.

I have a theory that when TZ is not set, Steam figures out the timezone by doing the equivalent of `readlink /etc/localtime`.

On NixOS, this results in:

    /nix/store/sf38jy6fka7w2h06gjlxfh8z122j2v5r-steam-usr-target/etc/localtime

and Steam isn't able to figure anything out. However, on Debian (where Steam chat still works), this results in:

    /usr/share/zoneinfo/Australia/Sydney

and Steam can figure out the timezone.

---

I just tested my theory on NixOS by doing this as root:
(Probably don't do this on your own system because it messes with the store)

    cd /nix/store/r9qphv5nsab91a8ap2jknwyfbigqkq9y-steam-fhs/etc
    mount -o remount,rw /nix/store/
    rm localtime 
    ln -s /host/etc/zoneinfo/Australia/Sydney localtime

and now Steam chat works!
