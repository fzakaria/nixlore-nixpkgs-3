From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] updated rustBeta & rustNightly; renamed rustUnstable to rustNightly
Date: Tue, 29 Nov 2016 12:44:20 +0000
Message-ID: <20780.c263560800@nixpkgs.nixlore.dev>
In-Reply-To: <20780@nixpkgs.nixlore.dev>
References: <20780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20780#issuecomment-263560800
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my sandbox build succeeded successfully but the ./print-hashes.sh script does not work:
```
./print-hashes.sh 2014-08-07
<?xml version="1.0" encoding="UTF-8"?>
<Error><Code>NoSuchKey</Code><Message>The specified key does not exist.</Message><Key>dist/rust-2014-08-07-i686-unknown-linux-gnu.tar.gz.sha256</Key><RequestId>177742A282651660</RequestId><HostId>Lvrwv8LcgiIRzYtsA4fzptEVGcVB5EBFpCMyUl0zqhbQMWRHNlJY2ptbpCdVcBqYCixpJuaN6yo=</HostId></Error><?xml version="1.0" encoding="UTF-8"?>
<Error><Code>NoSuchKey</Code><Message>The specified key does not exist.</Message><Key>dist/rust-2014-08-07-x86_64-unknown-linux-gnu.tar.gz.sha256</Key><RequestId>611E3E9AC855F4BA</RequestId><HostId>1V6hexxeHwAm3/MP5feZ7s5erMX0HHWZheowmafZYGatPb8FGdB3duafkEUSiLGzZV4BDF61uyM=</HostId></Error><?xml version="1.0" encoding="UTF-8"?>
<Error><Code>NoSuchKey</Code><Message>The specified key does not exist.</Message><Key>dist/rust-2014-08-07-i686-apple-darwin.tar.gz.sha256</Key><RequestId>33A2A8681F0F0A90</RequestId><HostId>52QI2A0IsdVSqEG3xKXt3htw8VcWaiLESfUMHEzWtjnV5NXS5TSHztm5Ft4+sriBwbmwqtISAec=</HostId></Error><?xml version="1.0" encoding="UTF-8"?>
<Error><Code>NoSuchKey</Code><Message>The specified key does not exist.</Message><Key>dist/rust-2014-08-07-x86_64-apple-darwin.tar.gz.sha256</Key><RequestId>E31D6EBAFFDFB41F</RequestId><HostId>ytjJGJa7kqx+2+tCtvTbErqkLZ2it/lYFkZHBrl63xP1igjtTY30wIDtIkrolht9CWwxlO3bzzs=</HostId></Error>
```
@the-kenny

don't know what to expect. can you advice? we also need the `depsSha256` which might be different and which requires me to build the expression. so how to build it with i686 as platform?
