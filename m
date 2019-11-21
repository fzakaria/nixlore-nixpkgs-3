From: "JamesReynolds" <JamesReynolds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ms-python.python vscode extension fails with "... Couldn't find a valid ICU package ..."
Date: Thu, 21 Nov 2019 17:36:56 +0000
Message-ID: <73810.c557193454@nixpkgs.nixlore.dev>
In-Reply-To: <73810@nixpkgs.nixlore.dev>
References: <73810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73810#issuecomment-557193454
X-GitHub-Login: JamesReynolds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just checked without the additional runtimeDependencies and unfortunately neither of System.Globalization.Native.so or System.Security.Cryptography.Native.OpenSsl.so parse to find icu or openssl as a dependency. If you add both rpaths to  System.Security.Cryptography.Native.OpenSsl.so then it breaks it - it must have _only_ SSL in its rpath - but System.Globalization.Native.so must have icu... I get the feeling this can only be fixed by manually calling patchelf.

Is there a way I can add in a hook to do this? postfixUp seems to get called _before_ autopatchElf is run - so the paths get destroyed by the later run.
