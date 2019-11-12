From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update contributors documentation for nix-review
Date: Tue, 12 Nov 2019 09:42:17 +0000
Message-ID: <73217.rc345102412@nixpkgs.nixlore.dev>
In-Reply-To: <73217.patch.e4c26a9a205d@nixpkgs.nixlore.dev>
References: <73217@nixpkgs.nixlore.dev> <73217.patch.e4c26a9a205d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73217#discussion_r345102412
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/submitting-changes.xml b/doc/contributing/submitting-changes.xml
> @@ -305,6 +305,11 @@ Additional information.
>      review uncommitted changes:
>  <screen>nix-shell -p nix-review --run "nix-review wip"</screen>
>     </para>
> +
> +   <para>
> +    review changes from last commit:
> +<screen>nix-shell -p nix-review --run "nix-review rev HEAD"</screen>

This could be even switched to the new `nix run`:
```suggestion
<screen>nix run nixpkgs.nix-review -c nix-review rev HEAD</screen>
```
This avoids pulling some dependencies/environment variables that `nix-shell` would do
