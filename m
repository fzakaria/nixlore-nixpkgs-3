From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network-manager: declarative config
Date: Sat, 09 Jan 2016 16:59:08 +0000
Message-ID: <12219.c170259777@nixpkgs.nixlore.dev>
In-Reply-To: <12219@nixpkgs.nixlore.dev>
References: <12219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12219#issuecomment-170259777
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wpa_passphrase` replaces the plain text passphrase.

For example, you would normally have this

```
network={ 
ssid="MySSID" 
psk="MyPassword" 
}
```

After running through wpa_passphrase, it would look like this but still work as well:

```
$ wpa_passphrase MySSID MyPassword
network={ 
  ssid="MySSID" 
  #psk="MyPassword" 
  psk=a66e97b9a1008a97285c78c2b95082bed3541d3dd01165b0128f7f3c18563797 
}
```

Remove the commented line and everything works just the same, except the PSK is no longer plain-text.
