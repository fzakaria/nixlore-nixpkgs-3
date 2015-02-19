From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updated fcgiwrap's systemd unit to match upstream version.
Date: Thu, 19 Feb 2015 21:11:26 +0000
Message-ID: <6440.c75136747@nixpkgs.nixlore.dev>
In-Reply-To: <6440@nixpkgs.nixlore.dev>
References: <6440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6440#issuecomment-75136747
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could use nixos types, but it's overkill, don't do it. You can however
check if the socket has prefix tcp or unix.

On Thu, Feb 19, 2015 at 8:39 PM, k0ral notifications@github.com wrote:

> I'm not sure how to properly test that, but I've set services.fcgiwrap.preforkProcesses
> = 4, sent multiple HTTP requests concurrently, and everything went fine,
> does that comply with your requirements ?
> 
> On an unrelated note, is there a way to define a sum type in nixlang, and
> pattern match it ? I'd like to improve the socket parameter to be either a
> unix socket with a path parameter, or a TCP socket with a URL + port
> parameter.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/6440#issuecomment-75120730.

## 

NixOS Linux http://nixos.org
