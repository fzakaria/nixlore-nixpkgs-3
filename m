From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot connect with updated wpa_supplicant
Date: Tue, 27 Oct 2015 12:14:10 +0000
Message-ID: <8332.c151471917@nixpkgs.nixlore.dev>
In-Reply-To: <8332@nixpkgs.nixlore.dev>
References: <8332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8332#issuecomment-151471917
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that eduroam works with our wpa_supplicant 2.5.
Redacted config:

```
network={
    ssid="eduroam"
    key_mgmt=WPA-EAP
    eap=TTLS
    identity="XXXX@eduroam.mwn.de"
    subject_match="radius.lrz.de"
    anonymous_identity="anonymous@mwn.de"
    password="XXXXX"
    ca_cert="/etc/ssl/certs/dtag_root.crt"
    phase2="auth=PAP"
}
```

See here for the configuration:
https://www.lrz.de/services/netz/mobil/802_1x/802_1x-linux/

(Actually should prefer PEAP/MSCHAPv2 but something needs to be enabled at compile time and haven't had time to debug so far)
