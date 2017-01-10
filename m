From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: compress-man-pages.sh broken by recent changes in 'master'
Date: Tue, 10 Jan 2017 16:24:38 +0000
Message-ID: <21777.c271622249@nixpkgs.nixlore.dev>
In-Reply-To: <21777@nixpkgs.nixlore.dev>
References: <21777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21777#issuecomment-271622249
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what git bisect had to say:

    git bisect start
    # good: [e17b483669535d60d802cc979cad5e463e8ea114] glslang, spirv-tools, vulkan-loader: add metainformation
    git bisect good e17b483669535d60d802cc979cad5e463e8ea114
    # bad: [3aca77a7f24f8c4e11dc4ef2a9a596e4d84b774d] universal-ctags: 2016-12-17 -> 2017-01-08
    git bisect bad 3aca77a7f24f8c4e11dc4ef2a9a596e4d84b774d
    # bad: [674a2077dd10600e2f56c0824a0d0a0f5456e0ec] r-modules: fix rJava package
    git bisect bad 674a2077dd10600e2f56c0824a0d0a0f5456e0ec
    # good: [1f6bb81b06a0e5511153404ffd68ac5acc636cd3] Merge pull request #21679 from volth/chromium-command-line-args
    git bisect good 1f6bb81b06a0e5511153404ffd68ac5acc636cd3
    # good: [99c8e8e71f734ebc48ac6d3e8a6ac3e760ca7529] Merge pull request #21711 from mimadrid/fix/picard
    git bisect good 99c8e8e71f734ebc48ac6d3e8a6ac3e760ca7529
    # bad: [d442a0ffc0ad7e33fa0fddaf0365caf80193a224] wine*: fixup build by using older flex
    git bisect bad d442a0ffc0ad7e33fa0fddaf0365caf80193a224
    # good: [ea7b252c9ae0117b8f150950d730a7445d3f5e2d] Merge branch 'master' into staging
    git bisect good ea7b252c9ae0117b8f150950d730a7445d3f5e2d
    # bad: [f803270b7e00fa7124282809838d5652083b6aad] bash: switch the default 4.3 -> 4.4
    git bisect bad f803270b7e00fa7124282809838d5652083b6aad
    # good: [be489cf48ca25a2e8349ff2dcce82a2738e17290] gnused: 4.2.2 -> 4.3
    git bisect good be489cf48ca25a2e8349ff2dcce82a2738e17290
    # good: [6f2840c158e93d4d40bd6557078c2f539cb39cbb] Merge #21661: coreutils: build with xattr support
    git bisect good 6f2840c158e93d4d40bd6557078c2f539cb39cbb
    # good: [57fc4d21b717410d0c044609e3182a0df96acfa8] bash-4.4: p0 -> p5 + a security patch from Gentoo
    git bisect good 57fc4d21b717410d0c044609e3182a0df96acfa8
    # first bad commit: [f803270b7e00fa7124282809838d5652083b6aad] bash: switch the default 4.3 -> 4.4

f803270b7e00fa7124282809838d5652083b6aad is the first bad commit
Author: Vladimír Čunát <vcunat@gmail.com>
Date:   Thu Jan 5 01:07:36 2017 +0100

    bash: switch the default 4.3 -> 4.4

    ... and remove the now-unused 4.3 expression.
