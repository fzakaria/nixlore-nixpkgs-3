From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VCV Rack build broken
Date: Thu, 24 Oct 2019 09:30:40 +0000
Message-ID: <71189.c545832899@nixpkgs.nixlore.dev>
In-Reply-To: <71189@nixpkgs.nixlore.dev>
References: <71189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71189#issuecomment-545832899
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I read that correctly, you only override the src attribute. The only difference for src is that in the PR no submodules are included. This leads to your error, as the submodules are missing in the dep directory.

You could try overriding the whole package instead of just the source. There are other changes as well, like a different glfw version and removing a function call that requires a different glfw version in the first place.
