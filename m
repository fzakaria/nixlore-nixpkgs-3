From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Patches for WPA/WPA2 KRACK
Date: Tue, 17 Oct 2017 21:55:00 +0000
Message-ID: <30466.c337384672@nixpkgs.nixlore.dev>
In-Reply-To: <30466@nixpkgs.nixlore.dev>
References: <30466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30466#issuecomment-337384672
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj You can actually do this through Git if you have the repo cloned:

```sh
if (git merge-base --is-ancestor ea50efc HEAD && git merge-base --is-ancestor 629965a HEAD) || \
   (git merge-base --is-ancestor 83388e7 HEAD && git merge-base --is-ancestor d1c53cd HEAD); then
  echo "wpa_supplicant and hostapd patched"
else
  echo "wpa_supplicant and hostapd NOT patched"
fi
```
