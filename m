From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: heroku fails to run due to invalid interpreter
Date: Fri, 06 May 2016 09:01:40 +0000
Message-ID: <15262.c217390050@nixpkgs.nixlore.dev>
In-Reply-To: <15262@nixpkgs.nixlore.dev>
References: <15262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15262#issuecomment-217390050
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The heroku "binary" is really a ruby wrapper, so we need we dig into the ruby code to find the part where the go binary is being called and then prefix that with the correct interpreter. Looks a little bit messy to me...
