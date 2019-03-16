From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: firefox/wrapper.nix: make firefox wrapper configurable by the user
Date: Sat, 16 Mar 2019 14:58:27 +0000
Message-ID: <57554.rc266203870@nixpkgs.nixlore.dev>
In-Reply-To: <57554.patch.38698268c2ab@nixpkgs.nixlore.dev>
References: <57554@nixpkgs.nixlore.dev> <57554.patch.38698268c2ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57554#discussion_r266203870
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/package-notes.xml b/doc/package-notes.xml
> @@ -654,6 +654,68 @@ overrides = self: super: rec {
> [...]
> +   </para>
> +
> +   <para>
> +    For example the option <literal>media.autoplay.default=1</literal> which
> +    disables autoplaying videos, could be specified as follows (the syntax of
> +    AutoConfig is a superset of user.js):
> +<programlisting>
> +firefox.override { extraPrefs = '' pref("media.autoplay.default",1); ''; }

I'd prefer this to be split up over multiple lines for readability:

```
firefox.override {
  extraPrefs = ''
    pref("media.autoplay.default",1);
  '';
}
```
