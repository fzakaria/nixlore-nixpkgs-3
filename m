From: "mickours" <mickours@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add elfutils dev packages for libdw (and others)
Date: Wed, 22 Nov 2017 22:49:51 +0000
Message-ID: <31940.c346493863@nixpkgs.nixlore.dev>
In-Reply-To: <31940@nixpkgs.nixlore.dev>
References: <31940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31940#issuecomment-346493863
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @jtojnar,

Actually, I found out that my problem comes from the options in my package. 

I add several dependencies to add for a specific features but I used ``optionnal`` instead of ``optionnals`` with an **s**. 

Like to add to my buildInputs I used ``++ stdenv.lib.optional myFeatureSupport [ libunwind elfutils]`` and it silently don't add it my list of inputs. :-/  

Thanks again and sorry for that.
