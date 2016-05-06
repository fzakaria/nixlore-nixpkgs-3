From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: support installing wheels
Date: Fri, 06 May 2016 17:01:11 +0000
Message-ID: <15010.c217499162@nixpkgs.nixlore.dev>
In-Reply-To: <15010@nixpkgs.nixlore.dev>
References: <15010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15010#issuecomment-217499162
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I'm quite happy with the current solution for now and much prefer explicit things than heuristics.

If I were to improve this further I think splitting the derivation in two, a pythonSetuptoolsPackage and a pythonWheelsPackage might make more sense. They don't really share a lot of things anyways. Then on top of that we could have a heuristic that generates one of either based on the url file extension.
