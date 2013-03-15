From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wicd failure
Date: Fri, 15 Mar 2013 11:05:39 +0000
Message-ID: <379.c14954975@nixpkgs.nixlore.dev>
In-Reply-To: <379@nixpkgs.nixlore.dev>
References: <379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379#issuecomment-14954975
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `ImportError: could not import gio` part concerns me a bit as I recently ran up against that when trying to package something else. I suspect it's disabled in pygobject (with --disable-introspection), although I could be wrong. If it exists somewhere in the pygobject site-packages directory then it may just need to be added to the PYTHONPATH in the same way that the other modules are. I really hope so, I made some attempts at enabling introspection but I didn't get it working.
