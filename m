From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: 1.15.0 -> 1.17.0
Date: Thu, 15 Jun 2017 23:52:23 +0000
Message-ID: <26275.rc122338495@nixpkgs.nixlore.dev>
In-Reply-To: <26275.patch.1e0866e06483@nixpkgs.nixlore.dev>
References: <26275@nixpkgs.nixlore.dev> <26275.patch.1e0866e06483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26275#discussion_r122338495
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/print-hashes.sh b/pkgs/development/compilers/rust/print-hashes.sh
> @@ -1,8 +1,21 @@
> [...]
> +DATE=$1
> +VERSION=$2
> +
> +if [[ -z  $DATE ]]
> +then
> +    echo "No date supplied"
> +    exit -1
> +fi

This doesn't appear to work:
```
grahamc@Morbo> ./print-hashes.sh 2017-06-08 1.17.0
<?xml version="1.0" encoding="UTF-8"?>
<Error><Code>NoSuchKey</Code><Message>The specified key does not exist.</Message><Key>dist/2017-06-08/rust-1.17.0-i686-unknown-linux-gnu.tar.gz.sha256</Key><RequestId>C34D6395F7683D89</RequestId><HostId>lr90iQsHnNluvVulVA4Nbf0S96ZYksq0aGQeZ3FBKO+L2ATnW7SV7ujZnG2rOzENjTTzvy5LhHY=</HostId></Error><?xml version="1.0" encoding="UTF-8"?>
<Error><Code>NoSuchKey</Code><Message>The specified key does not exist.</Message><Key>dist/2017-06-08/rust-1.17.0-x86_64-unknown-linux-gnu.tar.gz.sha256</Key><RequestId>33D783FED92A3750</RequestId><HostId>cr7TZsC9Xe29GI9sCWJhSxc0FpXboooNOwZHln0ZsBKnO5djQEQG5bP7uNDvKaIE438Dxl9Cw44=</HostId></Error><?xml version="1.0" encoding="UTF-8"?>
<Error><Code>NoSuchKey</Code><Message>The specified key does not exist.</Message><Key>dist/2017-06-08/rust-1.17.0-i686-apple-darwin.tar.gz.sha256</Key><RequestId>236CB3DD279BECAE</RequestId><HostId>xyplFt5QbqswtiSOQxH8mUpLBLKuBC+3T92kKD7V+9KqjKKqYbB1Y+kHDycz+dNu6zeQ5hTTd2w=</HostId></Error><?xml version="1.0" encoding="UTF-8"?>
<Error><Code>NoSuchKey</Code><Message>The specified key does not exist.</Message><Key>dist/2017-06-08/rust-1.17.0-x86_64-apple-darwin.tar.gz.sha256</Key><RequestId>6591E6D2614E1664</RequestId><HostId>fimagRKeC4GecGI/YFO0MDvtaUibYKh3vlFY7eIvoKlTH5/LVxk949K1ryXBGixiMo7d0NSwpwk=</HostId></Error>%                                                                                                                  
```
when using https://static.rust-lang.org/dist/channel-rust-stable-date.txt
