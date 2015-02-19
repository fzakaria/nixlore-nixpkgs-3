From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updated fcgiwrap's systemd unit to match upstream version.
Date: Thu, 19 Feb 2015 19:39:00 +0000
Message-ID: <6440.c75120730@nixpkgs.nixlore.dev>
In-Reply-To: <6440@nixpkgs.nixlore.dev>
References: <6440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6440#issuecomment-75120730
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how to properly test that, but I've set `services.fcgiwrap.preforkProcesses = 4`, sent multiple HTTP requests concurrently, and everything went fine, does that comply with your requirements ?

On an unrelated note, is there a way to define a sum type in nixlang, and pattern match it ? I'd like to improve the socket parameter to be either a unix socket with a path parameter, or a TCP socket with a URL + port parameter.
