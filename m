From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Thu, 12 Dec 2019 12:27:21 +0000
Message-ID: <53843.c564986558@nixpkgs.nixlore.dev>
In-Reply-To: <53843@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#issuecomment-564986558
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well spotted.

Though when I remove `services.xserver.displayManager.defaultSession = "pantheon";` it will still fail:

```
[+16.70s] DEBUG: Greeter requests session default
[+16.71s] DEBUG: Seat seat0: Failed to find session configuration default
[+16.71s] DEBUG: Seat seat0: Can't find session 'default'
```

![Screenshot from 2019-12-12 12-01-25](https://user-images.githubusercontent.com/705123/70706890-27d46a00-1cd7-11ea-8e46-341e9755d0d2.png)

No session will be selected in the greeter:

![Screenshot from 2019-12-12 03-54-36](https://user-images.githubusercontent.com/705123/70706892-27d46a00-1cd7-11ea-97cd-53d9bd49cb4a.png)

This is most likely because LightDM falls back to `user-session=default` and the elementary greeter cannot handle unknown sessions: https://github.com/elementary/greeter/issues/368

This is not an issue with default gtk greeter, which will choose first session in the list when default/last session does not exist.

Also verified that the `user-session` key works as a initialSession/weakDefaultSession.
