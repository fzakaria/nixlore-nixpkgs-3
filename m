From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arelle: 2017-06-01 -> 2017-08-24
Date: Fri, 15 Sep 2017 21:34:47 +0000
Message-ID: <29435.rc139254982@nixpkgs.nixlore.dev>
In-Reply-To: <29435.patch.d15c019edd15@nixpkgs.nixlore.dev>
References: <29435@nixpkgs.nixlore.dev> <29435.patch.d15c019edd15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29435#discussion_r139254982
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arelle/tests.patch b/pkgs/development/python-modules/arelle/tests.patch
> @@ -0,0 +1,32 @@
> [...]
> +--- c/arelle/ValidateFilingText.py
> ++++ i/arelle/ValidateFilingText.py
> +@@ -16,7 +16,7 @@ XMLdeclaration = re.compile(r"<\?xml.*\?>", re.DOTALL)
> + XMLpattern = re.compile(r".*(<|&lt;|&#x3C;|&#60;)[A-Za-z_]+[A-Za-z0-9_:]*[^>]*(/>|>|&gt;|/&gt;).*", re.DOTALL)
> + CDATApattern = re.compile(r"<!\[CDATA\[(.+)\]\]")
> + #EFM table 5-1 and all &xxx; patterns
> +-docCheckPattern = re.compile(r"&\w+;|[^0-9A-Za-z`~!@#$%&\*\(\)\.\-+ \[\]\{\}\|\\:;\"'<>,_?/=\t\n\r\m\f]") # won't match &#nnn;
> ++docCheckPattern = re.compile(r"&\w+;|[^0-9A-Za-z`~!@#$%&\*\(\)\.\-+ \[\]\{\}\|\\:;\"'<>,_?/=\t\n\r\f]") # won't match &#nnn;

I had to look this up. The table mentioned in the comment ( EFM table 5-1 in https://www.sec.gov/info/edgar/edgarfm-vol2-v25.pdf ) does not seem to include anything that warrants the `\m`. Also it's hard to find a meaning for `\m` in a python regex. Probably ok. I'll check with the author asynchronously.
