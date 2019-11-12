From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update contributors documentation for nix-review
Date: Tue, 12 Nov 2019 09:47:43 +0000
Message-ID: <73217.rc345105204@nixpkgs.nixlore.dev>
In-Reply-To: <73217.rc345102412@nixpkgs.nixlore.dev>
References: <73217@nixpkgs.nixlore.dev> <73217.rc345102412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73217#discussion_r345105204
X-GitHub-Login: markuskowa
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

Then for all three list items:
```suggestion
   <para>
    review changes from pull request number 12345:
<screen>run nixpkgs.nix-review -c nix-review pr 12345</screen>
   </para>

   <para>
    review uncommitted changes:
<screen>run nixpkgs.nix-review -c nix-review wip</screen>
   </para>

   <para>
    review changes from last commit:
<screen>run nixpkgs.nix-review -c nix-review rev HEAD</screen>
   </para>
```
