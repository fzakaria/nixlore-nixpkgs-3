From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Style and shellchecks
Date: Mon, 29 Feb 2016 11:19:42 +0000
Message-ID: <13543.c190161720@nixpkgs.nixlore.dev>
In-Reply-To: <13543@nixpkgs.nixlore.dev>
References: <13543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13543#issuecomment-190161720
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg for the rare cases where you specifically need to check the existence of a variable I think that `[[ -v varname ]]` is better than `[ -z "${varname+1}" ]`. Hopefully future generations won't have to learn that that weird -z +1 hack.
