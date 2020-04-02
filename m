From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bigbluebutton: init at 2.2.2
Date: Thu, 02 Apr 2020 19:00:10 +0000
Message-ID: <83072.c608045380@nixpkgs.nixlore.dev>
In-Reply-To: <83072@nixpkgs.nixlore.dev>
References: <83072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83072#issuecomment-608045380
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so today I tried looking at packaging myself by installing BBB into an Ubuntu 16.04 (it's what they recommend) VM.
So what's now running is:
- haveged
- nginx
- Some NodeJS services
- MongoDB
- Etherpad
- Some Tomcat/Spring/whatever Java services
  - Audio
  - Video
  - Screensharing
  - MCS
- Libreoffice
- Kurento Media Server
- Red5
- Some transcoder
- Freeswitch
- Redis

Also the webinterface **only** comes as Docker compose image and consists of:
- Rails Puma
- PostgreSQL

All (or probably most) of these components need some nixpkgs integration :/
