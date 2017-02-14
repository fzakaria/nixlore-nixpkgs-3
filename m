From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: compress-man-pages.sh broken by recent changes in 'master'
Date: Tue, 14 Feb 2017 15:47:01 +0000
Message-ID: <21777.c279744808@nixpkgs.nixlore.dev>
In-Reply-To: <21777@nixpkgs.nixlore.dev>
References: <21777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21777#issuecomment-279744808
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The root cause of this is that `GLOBIGNORE` does not work the way it sounds. One way to fix this would be to forget about setting `GLOBIGNORE` in `compress-man-pages.sh` and instead test each candidate filename and skip it if it's already compressed.
