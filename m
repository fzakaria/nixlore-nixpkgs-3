From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Fri, 14 Apr 2017 08:34:34 +0000
Message-ID: <24844.c294116306@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-294116306
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, exactly. Although I'm not sure your statistics for hits are correct though — It's possible that all of the `open` calls result in the FD 3 but not guaranteed I think, so rather than `grep "open.*so.*= 3.*"` you'd probably want to `grep "open.*so.*= [^-].*"` so that every non-negative return value is considered a success.
