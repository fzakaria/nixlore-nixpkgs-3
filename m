From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: added option `security.acme.preliminarySelfsigned`
Date: Tue, 31 May 2016 19:51:09 +0000
Message-ID: <15562.c222800049@nixpkgs.nixlore.dev>
In-Reply-To: <15562@nixpkgs.nixlore.dev>
References: <15562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15562#issuecomment-222800049
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for all the feedback.

@domenkozar The last part of the documentation is now removed/altered.
`mkdir` of webroot is somewhat outside the scope of this PR. For preliminary self-signed certificates the webroot isn't really needed. I can do a separate PR, because I think the code needs some cleanup/refactor anyway. Maybe after or combined with the PR of @fpletz?

@fpletz Sounds good. The ordering is related to both ACME and Nginx. I was thinking of having separate integration modules for nginx<->acme that can be enabled separately, but that might be overkill.
I'm interested in seeing the additional ACME - Nginx support PR!
