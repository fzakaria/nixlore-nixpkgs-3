From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Fri, 20 Jul 2018 01:58:15 +0000
Message-ID: <43833.c406465940@nixpkgs.nixlore.dev>
In-Reply-To: <43833@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#issuecomment-406465940
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess in general it can be a good heuristic, but you really need to be able to override the decision. For one, anything in a `dev` output should use native packages. And probably there will be cases that a script is/needs to be patched before copying to `$out`.
