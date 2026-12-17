From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx-mdinclude: fix build
Date: Thu, 17 Dec 2026 12:40:07 +0000
Message-ID: <588103.rc4962265139@nixpkgs.nixlore.dev>
In-Reply-To: <588103.rc4573572295@nixpkgs.nixlore.dev>
References: <588103@nixpkgs.nixlore.dev> <588103.rc4573572295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588103#discussion_r4962265139
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-mdinclude/default.nix b/pkgs/development/python-modules/sphinx-mdinclude/default.nix
> @@ -38,6 +38,10 @@ buildPythonPackage rec {
>  
>    nativeCheckInputs = [ pytestCheckHook ];
>  
> +  disabledTests = [
> +    "test_inline_html"

After some investigation, I can confirm that this is a real bug. The plugin generates malformed RST when converting Markdown with inline HTML:

The plugin translates `this is <s>html</s>.` into `` this is :raw-html-md:`<s>`html</s>. `` instead of `` this is :raw-html-md:`<s>html</s>`. ``

I'll see if I can offer a fix.
