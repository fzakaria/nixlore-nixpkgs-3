From: "M-Gregoire" <M-Gregoire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: switch to libsecret and use it by default
Date: Sat, 01 Dec 2018 20:10:43 +0000
Message-ID: <51044.c443454821@nixpkgs.nixlore.dev>
In-Reply-To: <51044@nixpkgs.nixlore.dev>
References: <51044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51044#issuecomment-443454821
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, thank you for taking the time to work on the nextcloud client!

## The issues

I've tried using you branch for `nextcloud-client` and made a couple tests:
- Each time I restart nextcloud-client, I'm prompted with `You have been logged out of my@email.com as user me. Please login again`, with the following screen.
![2018-12-01-205551_810x664_scrot](https://user-images.githubusercontent.com/9469313/49332376-77ecfc80-f5ac-11e8-8077-f329d27c17ab.png)

I have to enter my username/password then, it works.

- I also tried with an own cloud server (Not sure the compatibility with owncloud is very important...) and it work only right after setup. After the first restart, it asks for the username/password but redirect to the home page of owncloud wepapp instead of authenticating.
![2018-12-01-191956_812x663_scrot](https://user-images.githubusercontent.com/9469313/49332397-c7332d00-f5ac-11e8-833f-c4e101ae2ccd.png)

## The install

Just `nextcloud-client` installed from your branch without any override.

I still have `gnome-keyring` enabled but I don't believe this should be a problem:
```
  services.gnome3 = {
      gnome-keyring.enable = true;
      seahorse.enable = true;
  };
```
Is there anything else that should be installed ?

Note: The prompt is not the same as what I had when the keyring was improperly configured in the old version of `nextcloud-client`, I just had to type my password again, while in this case a get an iframe to get the token.

EDIT: I tried using an App token instead of my username/password but same result.
