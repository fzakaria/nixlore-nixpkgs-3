From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] eunomia-font: init at 0.200
Date: Wed, 22 Aug 2018 08:08:36 +0000
Message-ID: <45358.c414948970@nixpkgs.nixlore.dev>
In-Reply-To: <45358@nixpkgs.nixlore.dev>
References: <45358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45358#issuecomment-414948970
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @xeji, thanks for having a look. I don't think there will be many bites shaved off, while increasing complexity. The fonts are distinct and independent, unlike (for instance) ansible which is about creating multiple instances of the same. There are even two different licenses. The 'code' is already much boilerplate - unzip file from URL, put into fonts directory, done. The description and longDescription are unique for each as well. Would it be okay to leave it as is?

Note that I agree having a generic fontsUnwrapper abstraction for this kind of data asset **would** be nice. Fonts unpacking is either looking into a folder *or* parsing extensions (.otf -> put into $out/shared/opentype/$fontFamilyName}, .ttf -> put into $out/shared/truetype/$fontFamilyName}, etcetera). However, writing that kind of handler is beyond my nix powers right now ... would be something to look into in the future though.
