From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser does not play videos anymore (without additonal packages)
Date: Sun, 19 Jun 2016 12:44:52 +0000
Message-ID: <15597.c226995469@nixpkgs.nixlore.dev>
In-Reply-To: <15597@nixpkgs.nixlore.dev>
References: <15597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15597#issuecomment-226995469
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug was introduced with the multiple outputs change.  In the qutebrowser wrapper, we added the path to the development output of qtmultimedia, and not the standard output, where the plugin lives.

Now we use the standard makeQtWrapper wrapper to add the path to the Qt plugins.  In other news, qutebrowser now has 3 wrappers...
