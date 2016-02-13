From: "benwbooth" <benwbooth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use File::Spec to remove double backslashes from grub conf file
Date: Sat, 13 Feb 2016 15:47:14 +0000
Message-ID: <12956.c183690541@nixpkgs.nixlore.dev>
In-Reply-To: <12956@nixpkgs.nixlore.dev>
References: <12956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12956#issuecomment-183690541
X-GitHub-Login: benwbooth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdorman, sorry, I somehow misread that part of your issue description. 

Maybe the problem with my original pull request was that Cwd::abs_path() returns undef if it fails to construct an absolute path from a given relative path. Based on a reading of the code I don't think File::Spec->canonpath has this issue, but in any case, I would be happy with any solution to this problem that both fixes the double backslash issue and doesn't break grub! @dezgeg's idea may be the more sensible one if it prevents any further issues like the one @mdorman experienced.

Thanks again for everyone's input on this issue.
