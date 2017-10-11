From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rabbit MQ management UI is not accessing when running with nixos 17.09 + docker 17.09
Date: Wed, 11 Oct 2017 12:42:04 +0000
Message-ID: <30289.c335796654@nixpkgs.nixlore.dev>
In-Reply-To: <30289@nixpkgs.nixlore.dev>
References: <30289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30289#issuecomment-335796654
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## On NixOS 17.09

Here is a bit more details with `netstat -nlp | grep 15672`:

```
tcp6       0      0 :::15672                :::*            LISTEN      771/dockerd
```

And also with `netstat -a | grep 15672`:

```
tcp        0      0 localhost:53564         localhost:15672         ESTABLISHED
tcp6       0      0 [::]:15672              [::]:*                  LISTEN
```

Notice, that the line with `ESTABLISHED` shows up when I try opening [http://127.0.0.1:15672](http://127.0.0.1:15672) in my browser. After browser stops asking for the content I see this:

```
tcp        0      0 localhost:53670         localhost:15672         FIN_WAIT2
tcp6       0      0 [::]:15672              [::]:*                  LISTEN     
```

And after some time (normally minutes), the one with `FIX_WAIT2` is getting removed by the system (I guess).

## On NixOS 17.03 (Docker 17.03.2)

![1](https://user-images.githubusercontent.com/449813/31441588-e9902116-ae93-11e7-8ca0-961de4c8c810.PNG)

![2](https://user-images.githubusercontent.com/449813/31441597-ef13248a-ae93-11e7-88fd-ae6bc9e398db.PNG)

In this case page is correctly loaded in the browser. But there is no additional connection established in this case. Or it is established and disconnected very fast!
