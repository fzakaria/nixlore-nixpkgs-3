From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splix: move to DRVs over PPDs
Date: Thu, 15 Mar 2018 16:45:27 +0000
Message-ID: <37048.c373444077@nixpkgs.nixlore.dev>
In-Reply-To: <37048@nixpkgs.nixlore.dev>
References: <37048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37048#issuecomment-373444077
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new code does not work:

![cups-failed](https://user-images.githubusercontent.com/28323/37477521-2cf3ffb4-2878-11e8-92f6-ce54a6fa5031.jpg)

There are some log entries that *might* be relevant:

~~~
Mar 15 17:34:45 peti cupsd[29637]: [CGI] cups-brf must be called as root
Mar 15 17:34:45 peti cupsd[29637]: [cups-deviced] PID 30230 (cups-brf) stopped with status 1!
~~~

and

~~~
Mar 15 17:35:37 peti cupsd[29637]: Setting Samsung_ML-2510_Series device-uri to "usb://Samsung/ML-2510%20Series?serial=3V21BKCP302074W." (was "file:///dev/null".)
Mar 15 17:35:37 peti cupsd[29637]: Setting Samsung_ML-2510_Series printer-is-accepting-jobs to 1 (was 0.)
Mar 15 17:35:37 peti cupsd[29637]: Setting Samsung_ML-2510_Series printer-is-shared to 0 (was 0.)
Mar 15 17:35:37 peti cupsd[29637]: Setting Samsung_ML-2510_Series printer-state to 3 (was 5.)
Mar 15 17:35:37 peti cupsd[29637]: [Client 27] Returning IPP server-error-internal-error for CUPS-Add-Modify-Printer (ipp://localhost/printers/Samsung_ML-2510_Series) from localhost
~~~
