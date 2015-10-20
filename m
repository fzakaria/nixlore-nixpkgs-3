From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] linux/make-bootstrap-tools: Add support for a real XZ and HTTPS in curl
Date: Tue, 20 Oct 2015 19:19:08 +0000
Message-ID: <8081.c149673872@nixpkgs.nixlore.dev>
In-Reply-To: <8081@nixpkgs.nixlore.dev>
References: <8081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8081#issuecomment-149673872
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, checking certs may be superfluous but it is becoming the trend to only
host tarballs over https. Just look at any project hosted on github as an
example. If they don't do any third party hosting it will only be available
over https. This was a problem for supporting http2 in curl as the project
needed was only hosted on GitHub but the bootstrap couldn't pull the
binaries directly.
On Tue, Oct 20, 2015 at 12:15 PM Vladimír Čunát notifications@github.com
wrote:

> IMO, using/supporting HTTPS down to bootstrapping level is rather
> superfluous. All fetches have checked hashes, so the only use case is when
> you update by invalidating hash and using the one from the error message,
> but we would better improve that workflow instead....
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/8081#issuecomment-149672954.
