From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: allow unsetting the --buildtype flag
Date: Tue, 24 Mar 2020 14:33:26 +0000
Message-ID: <82264.c603274127@nixpkgs.nixlore.dev>
In-Reply-To: <82264@nixpkgs.nixlore.dev>
References: <82264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82264#issuecomment-603274127
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `@Q` escapes a string for safe interpolation into a bash command.

Oh, it is documented as `parameter@operator` in the [bash manual](https://www.gnu.org/savannah-checkouts/gnu/bash/manual/bash.html#Shell-Parameter-Expansion).

It does not appear to prevent the `mesonBuildType` from splitting, thought:

```bash
mesonBuildType="test foo"
mesonFlags="--prefix=$prefix $mesonFlags"

mesonBuildType="${mesonBuildType-plain}"
mesonBuildTypeFlag="${mesonBuildType:+--buildtype=${mesonBuildType@Q} }"
mesonFlags="${crossMesonFlags+$crossMesonFlags }$mesonBuildTypeFlag$mesonFlags"
python3 -c 'import sys; print(sys.argv)' build $mesonFlags "${mesonFlagsArray[@]}"
```

produces `['-c', 'build', "--buildtype='test", "foo'", '--prefix=']`.
