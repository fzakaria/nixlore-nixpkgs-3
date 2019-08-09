From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ZFS: Adding ZED configuration options
Date: Fri, 09 Aug 2019 02:42:54 +0000
Message-ID: <64306.rc312312105@nixpkgs.nixlore.dev>
In-Reply-To: <64306.rc304015430@nixpkgs.nixlore.dev>
References: <64306@nixpkgs.nixlore.dev> <64306.rc304015430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64306#discussion_r312312105
X-GitHub-Login: infinisil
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

Don't mark as resolved unless it's actually resolved..
