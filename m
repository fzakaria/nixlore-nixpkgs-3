From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix texLiveFull on darwin
Date: Tue, 27 Aug 2013 02:03:25 +0000
Message-ID: <700.c23308542@nixpkgs.nixlore.dev>
In-Reply-To: <700@nixpkgs.nixlore.dev>
References: <700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/700#issuecomment-23308542
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovek323 what bothers me is /usr/include/tk.h which is impure and shouldn't have been picked up by the builder. tk isn't explicitly disabled in the builder, but since it isn't in the buildInputs we never even noticed it.
