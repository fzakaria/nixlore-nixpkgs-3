From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot connect with updated wpa_supplicant
Date: Sun, 27 Sep 2015 05:26:30 +0000
Message-ID: <8332.c143520748@nixpkgs.nixlore.dev>
In-Reply-To: <8332@nixpkgs.nixlore.dev>
References: <8332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8332#issuecomment-143520748
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there's a different problem in your case, notably not using a CA your machine recognizes:

> TLS: Certificate verification failed, error 19 (self signed certificate in certificate chain) depth 3 for '/C=SE/O=AddTrust AB/OU=AddTrust External TTP Network/CN=AddTrust External CA Root'

... but I'm no expert on these matters, and I do have _some_ "AddTrust External Root" in my `$SSL_CERT_FILE`.
