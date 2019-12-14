From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wordpress: no option to add languages
Date: Sat, 14 Dec 2019 21:21:26 +0000
Message-ID: <75598.c565754346@nixpkgs.nixlore.dev>
In-Reply-To: <75598@nixpkgs.nixlore.dev>
References: <75598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75598#issuecomment-565754346
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse i tried to do exactly what i wrote in the first message
${concatMapStringsSep "\n" (language: "cp -r ${language} $out/share/wordpress/wp-content/languages/${language.name}") cfg.languages}
 and the option:
    languages = mkOption {
          type = types.listOf types.path;
          default = [];
          description = ''
            List of path(s) to respective language(s) which are copied from the 'language' directory.
            <note><para>These languages need to be packaged before use, see example.</para></note>
          '';
          example = ''
            # Later
          '';
        };

this does not seem to work. even if i just simply try to add an already existing package like the theme i use, the language folder will not get created.
