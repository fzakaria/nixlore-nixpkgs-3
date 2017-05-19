From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: use environment variable for script name
Date: Fri, 19 May 2017 09:36:37 +0000
Message-ID: <24525.c302656968@nixpkgs.nixlore.dev>
In-Reply-To: <24525@nixpkgs.nixlore.dev>
References: <24525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24525#issuecomment-302656968
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(sorry, I was pretty busy for several months and forgot about this) 

Nice idea! We could also clear this environment variable after using: (pseudo code) 

```
if "NIX_SCRIPT_NAME" in sys.env:
  sys.argv[0] = sys.env["NIX_SCRIPT_NAME"] 
  del sys.env["NIX_SCRIPT_NAME"] 
else:
  # Fallback to old code
```
