From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] phpfpm: do not run anything as root
Date: Fri, 28 Jun 2019 10:39:47 +0000
Message-ID: <63156.c506689405@nixpkgs.nixlore.dev>
In-Reply-To: <63156@nixpkgs.nixlore.dev>
References: <63156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63156#issuecomment-506689405
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, I don't recall why the socket location was changed from `/run/phpfpm/` to `/run/phpfpm-${name}`. This is a breaking change and I can't seem to remember the justification for it at the moment. Something to do with permissions?

To prevent the user "user1" View the contents of the folder / run / phpfpm-example-php73.
Example:
```
sudo ls -lah /run | grep phpfpm
drwxr-x---  2 user1   user1    60 июн 27 22:05 phpfpm-example-php72
drwxr-x---  2 user2   user2    60 июн 27 22:05 phpfpm-example-php73

sudo ls -lah /run/phpfpm-example-php72

drwxr-x---  2 user1   user1    60 июн 27 22:05 .
drwxr-xr-x 22 root    root    620 июн 28 13:28 ..
srw-------  1 user1   user1     0 июн 27 22:05 php72.sock.sock

sudo ls -lah /run/phpfpm-example-php73

drwxr-x---  2 user2   user2    60 июн 27 22:05 .
drwxr-xr-x 22 root    root    620 июн 28 13:28 ..
srw-------  1 user2   user2     0 июн 27 22:05 php73.sock.sock
```
