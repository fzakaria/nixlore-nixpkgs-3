From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The Eclipse executable launcher was unable to locate its companion shared library
Date: Wed, 02 Sep 2015 20:24:31 +0000
Message-ID: <9587.c137233031@nixpkgs.nixlore.dev>
In-Reply-To: <9587@nixpkgs.nixlore.dev>
References: <9587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9587#issuecomment-137233031
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this case should be fine again after some commits already in both master and 15.09 #9562. Can you confirm it?

Now only `wrapProgram` specifies `-a` by default, not `makeWrapper` anymore (it did only for a brief period). Also, `--argv0 newA0` is accepted to override it. /cc @ttuegel for argv0 issue reference. (EDITed to reshuffle sentences around.)
