From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntpd 'adjtime failed: Invalid argument'
Date: Mon, 09 Apr 2018 19:37:11 +0000
Message-ID: <31885.c379869100@nixpkgs.nixlore.dev>
In-Reply-To: <31885@nixpkgs.nixlore.dev>
References: <31885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31885#issuecomment-379869100
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem and switched to timesyncd just to get `date` to return something sane again. I don't know whether this will resolve things long term. 

On the Arch wiki `openntpd adjtime failed: Invalid argument` is also documented as common issue. It is my understanding that with dozens of NTP servers available globally showing the wrong time shouldn't be a major technical challenge.

openntpd doesn't cope with changes larger than 1000 seconds, IIRC, and as such other machinery might have to check via some quorom method in such cases by default. E.g. when asking Google what the current time is would be pretty reliable, given that they use atomic clocks. 

In short, openntpd as it is currently (on 17.09 release channel) being distributed and configured within NixOS is not a reliable method to make `date` return an answer which is reasonable (my clock was about a day in the future). 

If there is a method to keep time which already has the reliability I am looking for, I am all ears. I know Google also runs a free time service which smooths time. I don't know the real world reliability of that over time, but it would be of interest to see data on that too and perhaps switch to it as default. Then, if other providers implement a similar method, there would also be redundancy.
