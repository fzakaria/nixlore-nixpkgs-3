From: "ralismark" <ralismark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clight module doesn't assert latitude and longitude are set
Date: Sat, 11 Mar 2023 05:32:41 +0000
Message-ID: <83923.c1464832265@nixpkgs.nixlore.dev>
In-Reply-To: <83923@nixpkgs.nixlore.dev>
References: <83923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83923#issuecomment-1464832265
X-GitHub-Login: ralismark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR https://github.com/NixOS/nixpkgs/pull/84154 was made to address this issue, but doesn't seem to resolve it since the assertion tries to read `location.latitude`, raising `error: The option 'location.latitude' is used but not defined`.

However, is this really an issue? `services.redshift` similarly uses location.latitude/longitude without any sort of explicit documentation or assertions, and the error message points to the exact option you need to look into.
