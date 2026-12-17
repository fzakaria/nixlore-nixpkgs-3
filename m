From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_rocqPackages.ITree:_5.5.1_=E2=86=92_5.5.2?=
Date: Thu, 17 Dec 2026 06:57:43 +0000
Message-ID: <603524.rc4958403958@nixpkgs.nixlore.dev>
In-Reply-To: <603524.patch.969acb44a94c@nixpkgs.nixlore.dev>
References: <603524@nixpkgs.nixlore.dev> <603524.patch.969acb44a94c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603524#discussion_r4958403958
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/jasmin/default.nix b/pkgs/development/rocq-modules/jasmin/default.nix
> @@ -20,13 +20,15 @@
>      in
>      with lib.versions;
>      lib.switch coq.coq-version [
> -      (case (range "9.0" "9.1") "2026.09.0")
> +      (case (isEq "9.3") "2026.09.1")
> +      (case (range "9.0" "9.1") "2026.09.1")

So there is no version working on 9.2?
