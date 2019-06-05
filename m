From: "Fady-Ibra" <Fady-Ibra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-compose suddenly needs sudo
Date: Wed, 05 Jun 2019 18:20:31 +0000
Message-ID: <26023.c499198334@nixpkgs.nixlore.dev>
In-Reply-To: <26023@nixpkgs.nixlore.dev>
References: <26023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26023#issuecomment-499198334
X-GitHub-Login: Fady-Ibra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the reasons is that the current user has not been added to the docker group.
To check if the current user is in the docker group, we can use:
```
cat /etc/group | grep docker
```
If we do not see the current user in the output of the previous command, we will add it by using this command:
```
sudo gpasswd -a $USER docker
```

And lastly, we need to restart the docker service by using the command:
```
sudo service docker restart
```
