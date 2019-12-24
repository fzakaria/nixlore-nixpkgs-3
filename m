From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tests: Leftover tasks towards unified Python integration tests
Date: Tue, 24 Dec 2019 15:08:28 +0000
Message-ID: <72828.c568764139@nixpkgs.nixlore.dev>
In-Reply-To: <72828@nixpkgs.nixlore.dev>
References: <72828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72828#issuecomment-568764139
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can anybody explain me what `sendKeys` did before in perl?

It has no Python equivalent, there is only `send_key()`.

It did:

```perl
sub sendKeys {
    my ($self, @keys) = @_;
    foreach my $key (@keys) {
        $key = $charToKey{$key} if exists $charToKey{$key};
        $self->sendMonitorCommand("sendkey $key");
    }
}

sub sendChars {
    my ($self, $chars) = @_;
    $self->nest("sending keys ‘$chars’", sub {
        $self->sendKeys(split //, $chars);
    });
}
```

What does the `split //` do here?
