From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pcsclite: refactor
Date: Fri, 10 Feb 2017 03:17:35 +0000
Message-ID: <21991.c278847140@nixpkgs.nixlore.dev>
In-Reply-To: <21991@nixpkgs.nixlore.dev>
References: <21991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21991#issuecomment-278847140
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we could get useful insights from @FRidh as to why it is disabled, but I guess that it is to prevent just what you are doing. By ignoring LD_LIBRARY_PATH, we have control over the origin of libraries.
In nix, we use dynamic loading of fixed paths. A kind of shared static loading if you prefer.

The expected solution in this case is to patch the python sources of yibioath-desktop to hardcode the library location. As an added benefit, libykpers would be automatically detected as a runtime dependency.

The library name appears in `yubioath/core/legacy_otp.py` at line 96: `ykpers = YkPers('ykpers-1', '1')`. Replacing that line by `ykpers = YkPers("${yubikey-personnalisation}/lib/libykpers....so....")` should do it. If I understood this correctly, there would be no need to wrap the executable at all after this.

Now, I am not sure at all that this would solve the issue at hand. But I think it is worth trying. LD_PRELOAD is a hack and should remain so.
