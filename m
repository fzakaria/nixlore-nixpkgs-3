From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gettext: refactor and split in multiple packages
Date: Mon, 10 Feb 2020 19:54:40 +0000
Message-ID: <79171.rc377282332@nixpkgs.nixlore.dev>
In-Reply-To: <79171.patch.539417ba74dc@nixpkgs.nixlore.dev>
References: <79171@nixpkgs.nixlore.dev> <79171.patch.539417ba74dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79171#discussion_r377282332
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flatpak/fix-test-paths.patch b/pkgs/development/libraries/flatpak/fix-test-paths.patch
> @@ -35,14 +35,14 @@ index 0a0a28f1..16fd51fe 100755
> [...]
>   cat > fr.po <<EOF
>   msgid "Hello world"
>   msgstr "Bonjour le monde"
>   EOF
>   mkdir -p ${DIR}/files/fr/share/fr/LC_MESSAGES
>  -msgfmt --output-file ${DIR}/files/fr/share/fr/LC_MESSAGES/helloworld.mo fr.po
> -+@gettext@/bin/msgfmt --output-file ${DIR}/files/fr/share/fr/LC_MESSAGES/helloworld.mo fr.po
> ++@gettext-tools@/bin/msgfmt --output-file ${DIR}/files/fr/share/fr/LC_MESSAGES/helloworld.mo fr.po

```suggestion
+@gettext@/bin/msgfmt --output-file ${DIR}/files/fr/share/fr/LC_MESSAGES/helloworld.mo fr.po
```
