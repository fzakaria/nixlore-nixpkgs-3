From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Mon, 24 Sep 2018 14:54:45 +0000
Message-ID: <47159.c424003884@nixpkgs.nixlore.dev>
In-Reply-To: <47159@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#issuecomment-424003884
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `maintenance:install` does not work:
```
nextcloud# [    8.736117] Nextcloud[543]: {PHP} mkdir(): Read-only file system at /nix/store/lw7vbr6dqqgbar0zyvaa6c6vb8aardk8-nextcloud-14.0.0/lib/private/Setup.php#300
nextcloud# [    8.766589] sudo[531]: pam_unix(sudo:session): session closed for user nextcloud
nextcloud# [    8.768410] wm9iwqxgx0711hq76g1pflkbffq0h2in-unit-script-nextcloud-setup-start[496]: Set an admin password.
nextcloud# [    8.771361] wm9iwqxgx0711hq76g1pflkbffq0h2in-unit-script-nextcloud-setup-start[496]: Can't create or write into the data directory /nix/store/lw7vbr6dqqgbar0zyvaa6c6vb8aardk8-nextcloud-14.0.0/data
nextcloud# [    8.783804] systemd[1]: nextcloud-setup.service: Main process exited, code=exited, status=1/FAILURE
nextcloud# [    8.788311] systemd[1]: nextcloud-setup.service: Failed with result 'exit-code'.
```
