From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser: remove --no-remote option
Date: Wed, 19 Jun 2019 19:55:09 +0000
Message-ID: <63527.c503723029@nixpkgs.nixlore.dev>
In-Reply-To: <63527@nixpkgs.nixlore.dev>
References: <63527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63527#issuecomment-503723029
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalbasit the motivation is to reduce the risk of mixups when using tor browser along with vanilla firefox at the same time, primarily avoiding sending urls intended for tbb to the vanilla instance. Afair, the upstream wrapper no longer passes this flag explicitly, so this PR would bring us into line with upstream.

I do believe upstream is patched to behave as if no-remote was passed by default, however, requiring explicitly passing `-allow-remote` to get the same behavior as vanilla without no-remote. I've never needed this feature so never really thought too much about it or tested it out.
