From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to fix substitute stdenv command in setup.sh?
Date: Thu, 30 Mar 2017 13:51:51 +0000
Message-ID: <24372.c290417000@nixpkgs.nixlore.dev>
In-Reply-To: <24372@nixpkgs.nixlore.dev>
References: <24372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24372#issuecomment-290417000
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think awk is quite clean and capable for this. E.g. a quick `substituteAll` I came up with:

````
{
    split($0, literalParts, /@[a-z][a-zA-Z_0-9]*@/, variableParts);
    for (i in literalParts) {
        printf("%s", literalParts[i]);

        varPart = variableParts[i];
        if (varPart != "") {
            gsub(/@/, "", varPart);
            printf("%s", ENVIRON[varPart]);
        }
    }
    printf("\n");
}
````

That might use some GNU extensions, though.
