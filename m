From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ZFS: Adding ZED configuration options
Date: Tue, 30 Jul 2019 08:32:52 +0000
Message-ID: <64306.rc308596742@nixpkgs.nixlore.dev>
In-Reply-To: <64306.rc304015430@nixpkgs.nixlore.dev>
References: <64306@nixpkgs.nixlore.dev> <64306.rc304015430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64306#discussion_r308596742
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -299,7 +496,116 @@ in
> [...]
> +      email.options = mkOption {
> +        type = types.str;
> +        default = "-s '@SUBJECT' @ADDRESS@";
> +        description = ''
> +          Command-line options for the email program.
> +          The string @ADDRESS@ will be replaced with the recipient email address(es).
> +          The string @SUBJECT@ will be replaced with the notification subject;
> +          this should be protected with quotes to prevent word-splitting.

I fail to see what you mean by using types.listOf types.str.
