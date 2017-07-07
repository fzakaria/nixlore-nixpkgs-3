From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-foreign-env: hide warnings when setting PATH
Date: Fri, 07 Jul 2017 23:08:30 +0000
Message-ID: <27227.c313813189@nixpkgs.nixlore.dev>
In-Reply-To: <27227@nixpkgs.nixlore.dev>
References: <27227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27227#issuecomment-313813189
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patching foreign-env to only hide the path warnings looks quite ugly:

        if test "$key" = 'PATH'
          for i in (echo $value | tr ':' '\n')
            if test -d "$i"
              set -g -x PATH $PATH "$i"
            else
              set -g -x PATH $PATH "$i" ^/dev/null
            end
          end
        else
          set -g -x $key $value
        end
