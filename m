From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker: fails because no /var/run/docker.sock
Date: Thu, 05 Mar 2015 17:27:58 +0000
Message-ID: <6616.c77408667@nixpkgs.nixlore.dev>
In-Reply-To: <6616@nixpkgs.nixlore.dev>
References: <6616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6616#issuecomment-77408667
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, here I am again.

I'm in the "docker" group and I've added `virtualisation.docker.enable = true;` to my configuration.

I'm getting this error:

```
FATA[0000] Post http:///var/run/docker.sock/v1.16/containers/create?name=chrome: dial unix /var/run/docker.sock: permission denied. Are you trying to connect to a TLS-enabled daemon without TLS?
```

When running this docker call:

``` bash
docker run -it \
    --net host \
    --cpuset 0 \
    --memory 512mb \
    -v /tmp/.X11-unix:/tmp/.X11-unix \
    -e DISPLAY=unix$DISPLAY \
    -v $HOME/Downloads:/root/Downloads \
    -v $HOME/.config/google-chrome/:/data \
    -v /dev/snd:/dev/snd --privileged \
    --name chrome \
    jess/chrome
```

I have it from [here](https://blog.jessfraz.com/posts/docker-containers-on-the-desktop.html) (for reference)
