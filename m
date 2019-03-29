From: "zetok" <zetok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice-6.1.5.2 is broken (fails to open any files)
Date: Fri, 29 Mar 2019 17:54:56 +0000
Message-ID: <57957.c478092220@nixpkgs.nixlore.dev>
In-Reply-To: <57957@nixpkgs.nixlore.dev>
References: <57957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57957#issuecomment-478092220
X-GitHub-Login: zetok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I've just tried to unset all env vars except the ones that are absolutely needed with:

```sh
for ev in $(env | sed -E 's/([a-zA-Z0-9_]*)=.*/\1/')
do
    if [ $ev != "HOME" ] && [ $ev != "PATH" ] && [ $ev != "DISPLAY" ]
    then
        unset $ev
        echo
        echo "Unset: '$ev'"
        echo
        libreoffice
    fi
done
```

And LO with my user still fails to open the file via GUI.
