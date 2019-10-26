From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu-repo: init at 1.8.0
Date: Sat, 26 Oct 2019 11:43:42 +0000
Message-ID: <71992.c546595351@nixpkgs.nixlore.dev>
In-Reply-To: <71992@nixpkgs.nixlore.dev>
References: <71992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71992#issuecomment-546595351
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure. We're bringing the git as `checkInputs` so it should be the same.

The error looks like it's try to access the `HEAD` of an empty repository with no commits. At least, that's [what I've googled up](https://stackoverflow.com/a/12887486) and I can't think of any other possible cause.

I think that maybe the test is unstable, so let's restart the build to figure out (maybe).

@GrahamcOfBorg build mu-repo
