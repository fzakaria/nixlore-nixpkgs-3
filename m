From: "swarren83" <swarren83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocd service: init at 16.5.0
Date: Fri, 22 Jul 2016 20:14:30 +0000
Message-ID: <16273.c234644728@nixpkgs.nixlore.dev>
In-Reply-To: <16273@nixpkgs.nixlore.dev>
References: <16273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16273#issuecomment-234644728
X-GitHub-Login: swarren83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There should not be any tabs. I manually spaced each file.  `waitUntilSucceeds` does not seem to ever succeed in the gocd-server test.  I am not sure why the service is not starting during the test.  I manually tested the gocd-server service using `curl -I localhost:8153/go` and received a Header response with 302.  Do you have any nixos tests debugging foo that I can try?

```
curl -I localhost:8153/go
HTTP/1.1 302 Found
Date: Fri, 22 Jul 2016 20:28:03 GMT
Location: http://localhost:8153/go/
Content-Length: 0
```
