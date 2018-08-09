From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: patch wrong st-0.7 terminfo
Date: Thu, 09 Aug 2018 06:43:53 +0000
Message-ID: <44811.c411654268@nixpkgs.nixlore.dev>
In-Reply-To: <44811@nixpkgs.nixlore.dev>
References: <44811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44811#issuecomment-411654268
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least the [terminfo database](https://invisible-island.net/ncurses/terminfo.src.html), which can be viewed online, contains the corrected line:

    st-0.7|simpleterm 0.7,
        ccc,
        dim=\E[2m,
        initc=\E]4;%p1%d;rgb\:%p2%{255}%*%{1000}%/%2.2X/%p3%{255}%*
              %{1000}%/%2.2X/%p4%{255}%*%{1000}%/%2.2X\E\\,
        kcbt@, kent@, oc=\E]104\007,
        sgr=%?%p9%t\E(0%e\E(B%;\E[0%?%p6%t;1%;%?%p2%t;4%;%?%p1%p3%|
            %t;7%;%?%p4%t;5%;%?%p5%t;2%;%?%p7%t;8%;m,
        Ms=\E]52;%p1%s;%p2%s\007, kDN3=\E[1;3B, kDN5=\E[1;5B,
        kLFT3=\E[1;3D, kLFT5=\E[1;5D, kNXT3=\E[6;3~,
        kNXT5=\E[6;5~, kPRV3=\E[5;3~, kPRV5=\E[5;5~,
        kRIT3=\E[1;3C, kRIT5=\E[1;5C, kUP3=\E[1;3A, kUP5=\E[1;5A,
        use=ecma+strikeout, use=st-0.6,

It is the line with `Ms=` which reads `Ss=` in the ncurses-6.1 distribution tarball.

Comparing the file `misc/terminfo.src` from the [release download](https://invisible-island.net/datafiles/release/ncurses.tar.gz) and the [development download](https://invisible-island.net/datafiles/current/ncurses.tar.gz) you see, that the patch is already upstream:

    6263c6297
    <       Ss=\E]52;%p1%s;%p2%s\007, kDN3=\E[1;3B, kDN5=\E[1;5B,
    ---
    >       Ms=\E]52;%p1%s;%p2%s\007, kDN3=\E[1;3B, kDN5=\E[1;5B,

Also in the development source download is the following comment:

    # 2018-02-24
    #	+ correct Ss/Ms interchange in st-0.7 entry (tmux #1264) -TD

So yes, the patch is already upstream.
